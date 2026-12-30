type Trip = { route: string; departure: string };

export function departureFor(route: string, trips: readonly Trip[]): string | undefined {
  return trips.find((trip) => trip.route === route)?.departure;
}
