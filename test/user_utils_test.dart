import 'package:flutter_test/flutter_test.dart';

import 'package:user_directory_app/models/address.dart';
import 'package:user_directory_app/models/company.dart';
import 'package:user_directory_app/models/user.dart';
import 'package:user_directory_app/utils/user_utils.dart';

void main() {
  test(
    'sortAndFilterUsers removes users with empty websites and sorts by company name',
    () {
      final users = [
        User(
          id: 1,
          name: 'John',
          username: 'john',
          email: 'john@test.com',
          phone: '1111111111',
          website: '',
          company: Company(name: 'Z Company'),
          address: Address(
            street: 'Street 1',
            suite: 'Suite 1',
            city: 'City 1',
            zipcode: '111111',
          ),
        ),
        User(
          id: 2,
          name: 'Alice',
          username: 'alice',
          email: 'alice@test.com',
          phone: '2222222222',
          website: 'alice.com',
          company: Company(name: 'A Company'),
          address: Address(
            street: 'Street 2',
            suite: 'Suite 2',
            city: 'City 2',
            zipcode: '222222',
          ),
        ),
        User(
          id: 3,
          name: 'Bob',
          username: 'bob',
          email: 'bob@test.com',
          phone: '3333333333',
          website: 'bob.com',
          company: Company(name: 'B Company'),
          address: Address(
            street: 'Street 3',
            suite: 'Suite 3',
            city: 'City 3',
            zipcode: '333333',
          ),
        ),
      ];

      final result = sortAndFilterUsers(users);

      expect(result.length, 2);
      expect(result.first.company.name, 'A Company');
      expect(result.last.company.name, 'B Company');
    },
  );
}