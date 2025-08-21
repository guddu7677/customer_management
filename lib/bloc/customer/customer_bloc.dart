import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/customer.dart';
import '../../services/database_helper.dart';

// Events
abstract class CustomerEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadCustomers extends CustomerEvent {}

class AddCustomer extends CustomerEvent {
  final Customer customer;

  AddCustomer(this.customer);

  @override
  List<Object> get props => [customer];
}

class UpdateCustomer extends CustomerEvent {
  final Customer customer;

  UpdateCustomer(this.customer);

  @override
  List<Object> get props => [customer];
}

class DeleteCustomer extends CustomerEvent {
  final int customerId;

  DeleteCustomer(this.customerId);

  @override
  List<Object> get props => [customerId];
}

// States
abstract class CustomerState extends Equatable {
  @override
  List<Object> get props => [];
}

class CustomerInitial extends CustomerState {}

class CustomerLoading extends CustomerState {}

class CustomerLoaded extends CustomerState {
  final List<Customer> customers;

  CustomerLoaded(this.customers);

  @override
  List<Object> get props => [customers];
}

class CustomerError extends CustomerState {
  final String message;

  CustomerError(this.message);

  @override
  List<Object> get props => [message];
}

class CustomerOperationSuccess extends CustomerState {
  final String message;

  CustomerOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  CustomerBloc() : super(CustomerInitial()) {
    on<LoadCustomers>(_onLoadCustomers);
    on<AddCustomer>(_onAddCustomer);
    on<UpdateCustomer>(_onUpdateCustomer);
    on<DeleteCustomer>(_onDeleteCustomer);
  }

  Future<void> _onLoadCustomers(
    LoadCustomers event,
    Emitter<CustomerState> emit,
  ) async {
    emit(CustomerLoading());
    try {
      final customers = await _databaseHelper.getAllCustomers();
      emit(CustomerLoaded(customers));
    } catch (e) {
      emit(CustomerError('Failed to load customers: $e'));
    }
  }

  Future<void> _onAddCustomer(
    AddCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    try {
      await _databaseHelper.insertCustomer(event.customer);
      emit(CustomerOperationSuccess('Customer added successfully'));
      add(LoadCustomers()); // Reload customers
    } catch (e) {
      emit(CustomerError('Failed to add customer: $e'));
    }
  }

  Future<void> _onUpdateCustomer(
    UpdateCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    try {
      await _databaseHelper.updateCustomer(event.customer);
      emit(CustomerOperationSuccess('Customer updated successfully'));
      add(LoadCustomers()); // Reload customers
    } catch (e) {
      emit(CustomerError('Failed to update customer: $e'));
    }
  }

  Future<void> _onDeleteCustomer(
    DeleteCustomer event,
    Emitter<CustomerState> emit,
  ) async {
    try {
      await _databaseHelper.deleteCustomer(event.customerId);
      emit(CustomerOperationSuccess('Customer deleted successfully'));
      add(LoadCustomers()); // Reload customers
    } catch (e) {
      emit(CustomerError('Failed to delete customer: $e'));
    }
  }
}